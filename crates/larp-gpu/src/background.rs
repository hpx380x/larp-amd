//! `LARP_D3D12_BACKGROUND` (off by default; `=1` leaves the runtime's
//! background work as it is): switches off D3D12 runtime background shader
//! recompilation threads via `ID3D12Device6::SetBackgroundProcessingMode`
//! (adapted from DropItLikeItsHot / dsvk/bandaid, GPL-3.0-or-later).

use windows::Win32::Graphics::Direct3D12::{
    D3D12_BACKGROUND_PROCESSING_MODE_DISABLE_BACKGROUND_WORK, D3D12_MEASUREMENTS_ACTION_KEEP_ALL,
    ID3D12Device, ID3D12Device6,
};
use windows::core::Interface;

/// Called once the host device is made.
pub(crate) fn at_device(device: &ID3D12Device) {
    if std::env::var("LARP_D3D12_BACKGROUND").is_ok_and(|v| {
        let t = v.trim();
        t == "1" || t.eq_ignore_ascii_case("true") || t.eq_ignore_ascii_case("on")
    }) {
        tracing::info!("the runtime's background shader work is left as it is (LARP_D3D12_BACKGROUND=1)");
        return;
    }
    let Ok(device6) = device.cast::<ID3D12Device6>() else {
        tracing::warn!("LARP_D3D12_BACKGROUND: the device has no ID3D12Device6; background work left as it is");
        return;
    };
    // SAFETY: a plain device setting; no event or out value.
    let set = unsafe {
        device6.SetBackgroundProcessingMode(
            D3D12_BACKGROUND_PROCESSING_MODE_DISABLE_BACKGROUND_WORK,
            D3D12_MEASUREMENTS_ACTION_KEEP_ALL,
            None,
            None,
        )
    };
    tracing::info!(
        ok = set.is_ok(),
        "the runtime's background shader work is switched off (LARP_D3D12_BACKGROUND=1 turns it back on)"
    );
}
