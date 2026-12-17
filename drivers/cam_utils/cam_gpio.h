/* SPDX-License-Identifier: GPL-2.0-only */
#ifndef _CAM_GPIO_H_
#define _CAM_GPIO_H_

/* A row from the downstream qcom,gpio-req-tbl-* bindings. */
struct cam_gpio_entry {
	unsigned int gpio;
	unsigned long flags;
	const char *label;
};

#endif
