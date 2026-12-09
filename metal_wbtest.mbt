///|
test "metal_availability_and_device_probe" {
  let avail = is_available()
  match Device::create(validation=false) {
    Some(dev) => {
      assert_true(avail)
      assert_eq(dev.active_allocs(), 0)
      dev.destroy()
    }
    None => {
      // Off-macOS targets gracefully report unavailability without crashing.
      ignore(last_error())
    }
  }
}
