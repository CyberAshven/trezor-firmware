/* Test aid: the emulator calls sync() after each flash write, which flushes
 * every disk of the machine. The tests read the flash back through the same
 * mapping, so they do not need it. */
void sync(void) {}
