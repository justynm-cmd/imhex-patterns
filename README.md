# imhex-patterns

ImHex patterns I've put together while working through DFIR challenges.

## utmp.hexpat

Parses Linux `wtmp`, `btmp` and `utmp` files (64-bit glibc). It breaks each 384-byte record into its fields and shows the timestamps as real dates instead of raw epoch numbers.

I wrote it for the HTB Brutus Sherlock, but it should work on a wtmp from any normal 64-bit Linux box.

### Using it

Open the file in ImHex, paste the pattern into the Pattern Editor and hit Play. Then hover over the colored bytes to see what each field is.

You'll need the `std` and `type` libraries first (Extras → Content Store → Libraries). If you installed the Flatpak, they might not be there by default.
