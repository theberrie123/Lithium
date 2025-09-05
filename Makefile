ISO_NAME        = lithium.iso
ISO_DIR         = iso
KERNEL          = vmxez
INITRAMFS_DIR   = initramfs
INITRAMFS_IMG   = iso/boot/initramfs.cpio

GRUB_CFG        = $(ISO_DIR)/boot/grub/grub.cfg
QEMU_OPTS       = -cdrom iso/$(ISO_NAME) -m 512M 

.PHONY: all iso run clean

all: iso

$(ISO_DIR)/boot:
	mkdir -p $(ISO_DIR)/boot/grub

$(INITRAMFS_IMG): 
	cd $(INITRAMFS_DIR) && find . | cpio -H newc -o > ../$(INITRAMFS_IMG)

iso: $(ISO_DIR)/boot $(INITRAMFS_IMG)
	cp $(KERNEL) $(ISO_DIR)/boot/
	mkdir -p $(ISO_DIR)/boot/grub
	echo 'set timeout=5' > $(GRUB_CFG)
	echo 'set default=0' >> $(GRUB_CFG)
	echo 'menuentry "Lithium Xenon" {' >> $(GRUB_CFG)
	echo '    multiboot /boot/$(KERNEL)' >> $(GRUB_CFG)
	echo '    module /boot/initramfs.cpio' >> $(GRUB_CFG)
	echo '}' >> $(GRUB_CFG)
	rm -rf $(ISO_DIR)/$(ISO_NAME)
	grub-mkrescue -o $(ISO_DIR)/$(ISO_NAME) $(ISO_DIR)

run: iso
	qemu-system-i386 $(QEMU_OPTS)

clean:
	rm -rf $(ISO_DIR)
