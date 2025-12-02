#!/bin/bash/env vala --pkg gee-0.8 --pkg glib-2.0

using Gee;
using GLib;

struct Range {
	uint64 start;
	uint64 end; // Inclusive

	public void @foreach(Gee.ForallFunc<uint64?> f) {
		var x = this.start;	
		while (x <= this.end) {
			f(x);
			x++;
		}
	}
}


uint64 problem1(Gee.List<Range?> ranges) throws RegexError {
	uint64 sum = 0;

	var regex = new Regex("^(.+)\\1$");

	ranges.foreach((range) => {
		range.foreach((x) => {
			var match = regex.match(x.to_string());
			if (match) {
				sum += x;
			}
			return true;
		});
		return true;
	});

	return sum;
}

uint64 problem2(Gee.List<Range?> ranges) throws RegexError {
	uint64 sum = 0;

	var regex = new Regex("^(.+)\\1+$");

	ranges.foreach((range) => {
		range.foreach((x) => {
			var match = regex.match(x.to_string());
			if (match) {
				sum += x;
			}
			return true;
		});
		return true;
	});

	return sum;
}

int main() {

	var ranges = new ArrayList<Range?>.wrap ({ { 9100, 11052 }, { 895949, 1034027 }, { 4408053, 4520964 }, { 530773, 628469 }, { 4677, 6133 }, { 2204535, 2244247 }, { 55, 75 }, { 77, 96 }, { 6855, 8537 }, { 55102372, 55256189 }, { 282, 399 }, { 228723, 269241 }, { 5874512, 6044824 }, { 288158, 371813 }, { 719, 924 }, { 1, 13 }, { 496, 645 }, { 8989806846, 8989985017 }, { 39376, 48796 }, { 1581, 1964 }, { 699387, 735189 }, { 85832568, 85919290 }, { 6758902779, 6759025318 }, { 198, 254 }, { 1357490, 1400527 }, { 93895907, 94024162 }, { 21, 34 }, { 81399, 109054 }, { 110780, 153182 }, { 1452135, 1601808 }, { 422024, 470134 }, { 374195, 402045 }, { 58702, 79922 }, { 1002, 1437 }, { 742477, 817193 }, { 879818128, 879948512 }, { 407, 480 }, { 168586, 222531 }, { 116, 152 }, { 35, 54 } });

	try {
		stdout.printf("%" + uint64.FORMAT + "\n", problem1(ranges));
		stdout.printf("%" + uint64.FORMAT + "\n", problem2(ranges));
		return 0;
	} catch (Error e) {
		stderr.printf ("error: %s\n", e.message);
		return 1;
	}
}
