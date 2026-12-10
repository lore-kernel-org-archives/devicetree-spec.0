Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920846;
	b=0kWgcNLuAjTzt0um8P9NLNUWi5gTLTWCKFLvMmgNvYeAIKSeF60BUW7AxP2/x86sZT46
	 5TaqaiWjvJ1t7EfQJbL1xxIl3Ye6SdfkD/c2lSArx8rq9cOEtV6Dz85NwaAKjSGPiHZp0
	 P+/0WIWwAzlmjGI3v2zlcYT7he9Pkcj7Yc+7l86uM9JNEcGwy4bqGskqxxrqIbzg1dBli
	 PiBnoEZViTu4zJ+t5RqgPj3VWf3ZlyFirDt7ctLhwYei9ugpe2YrQAi1em10qjaqpshWa
	 ad7j33JAR7vJwxm2PYpJpzwjPWnCVMvI85n1vHSmAka2xeQWGnyLKZG3/xoHdZiTUfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rebCVvsTWLun1tQhIqqgL3zFwEi3jWPO7qSGRpIyPkE=;
	b=wINZSN31XYCgNq8P4KlPNMi+kEGyjy+Wm1wtnB5sfJ2U0UWAyK8CLRXUns8MsZ+n8mfd
	 MSdyiudGzp3994vdFvxI+EtiIIsKKFZV9dcPF+c1yBghgYJyWrzRyjeyjlbJV7mnDxviF
	 7KevOHAAW6jvAF96OFCps/hqLnUdBL+23dF5tpVAf218fV0OnFWTdQGFSE0cThXrBAj2a
	 WUdmgej6Q3XqNqISfpPk2bu29drfN4dbcAoxAyb46KmzTp902whOt0UXo+XOHwysVXpN8
	 yJ6pylfuFCoK7kyseipMh3FK3vhADaXfo5RsrnZsi4mlbM+RQWAPSJ4PqXNb9c9PW5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=RTEvZZ1X;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC78606A329
	for <devicetree-spec@vger.kernel.org>; Thu, 10 Dec 2026 16:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BC78606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=RTEvZZ1X
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso18755595e9.3
        for <devicetree-spec@vger.kernel.org>; Thu, 10 Dec 2026 08:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796920845; x=1797525645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rebCVvsTWLun1tQhIqqgL3zFwEi3jWPO7qSGRpIyPkE=;
        b=RTEvZZ1XH45tCTY9wnvI94nsoXO1rEHwX8SXET8JPCvvMZY5pFGD1na/QfY3hrzapK
         tkeDDuhA2JgD90MBIJAaGcWHXn+FnbjOt0ESWcywVZ6k4d4NEaC8f6p8/DJw6KMKURBf
         TMxkRz1vetMIQGF1OsCfbnKnBEj/Ze7MLRpj4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920845; x=1797525645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rebCVvsTWLun1tQhIqqgL3zFwEi3jWPO7qSGRpIyPkE=;
        b=SAh4jIxH4BLRf5iOeoi/QrmgbgTaXW/+tFVV4xWLDD6vK098dpAXstezLquQ6zdVg2
         wB0biixzWOgjJ6RKrHRzYfSIsHH/x0UZLMmeu9rvOu3lvQR2snS7o25EFtGW+yfthtrw
         5EpWiZR7rVRsQ7mdzRR0xb96VX/zOUe9UUpX4I8jE7SbDoN7nkNRppTHXPHAKUiLhq68
         /zJFOjjaSzW6MLhw8hhE2nsykcN2wsUgfBm2SCEWwZwLIWPzX86TNnZyOMBgl5R3Yezc
         49lQgEYSsqPqONKQ7d/muog4V6el7BQJu2+Qv7AE5nDuAOWl2GawNqA63lFWPz2oTaJW
         jv6g==
X-Forwarded-Encrypted: i=1; AL+hErHQ7DZRDsFnrt0sWI9sr8z7ipC3VVDix/u+aesFO7DTDNdVNcnoA3F9Whn/kL1XFhkqsr/0ZbyGRuWm1u5rphc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jjQHJ2wsW2ArUE95c6xx2ElKjXVEgUR/eayCcARfIwEvbhKFK
	R7NXgm4mB8tU380iqNKnhYFKdDToAjoS2DRaHy2tjYTzvg3faixXYzjubNgzBIt07nQ=
X-Gm-Gg: AZFdTZePYMAJI9srLbMOF7K0Ws516r2fNBUQzfMZ5z7SaiZI7whoIjqEypFHL5+KKqP
	a3jcsr5CQC8YYhM5oZo1+1NQdwPXF6zMsL54VTzCLGTk9oOhN9qKRNUxtq5N9jHdySG8r2vmYyL
	De9a7rWVYqar3bLbXC4oVJmWxULWH/8ugf9zyH7ED61LwdNwtYZ1vE1JZCzrT9xAjTLkZIlquLR
	3bkA44oJ6yL0gAgp1tI3SeTd0MTuxqaqHkgdxHeyglFjVsRMls8zfpq8/LpuzWksa1dKvmi0190
	SgfPMPO07a6ZcocYDYm2bu2Aq8DKZlGXQyiYmoMuljGyQ6GKV9Oyllbwjw1i5y3rrCOOlLTwE0D
	OEr3iqmbq8Fg551vqtj9kOAxi1wsobGORujAw68xdpKz7Ma6Og1+wPqjm9LN8OlEqqGcDYiFJ95
	5+8vyD72qAk3sko3WPWKAXX7qFjzFfA2Tii1vY/V4VGI4aCPYQbzd4Ib0UyvaP3TzyqbVFersSz
	oe7Fwd5dKjS9/imIoAHpJHTMWo+52kaOoC0ugsa6/FL8LeckeyIT9bDssew5Xoq/8hzV/KKkol/
	kQ5TSP49T5yZ6X//nXiZBJqhwqsibRzJHy3V/rIJfO69TYDtLq6WRRy7ixrbPgQ=
X-Received: by 2002:a05:600c:c167:b0:4bc:4de:39bf with SMTP id 5b1f17b1804b1-4bc0ed48430mr115311085e9.14.1796920844728;
        Thu, 10 Dec 2026 08:40:44 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2729944dsm1124515e9.5.2026.12.10.08.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:40:44 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Herve Codina <herve.codina@bootlin.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	l.rinaldi@arduino.cc,
	David Gibson <david@gibson.dropbear.id.au>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	David Lechner <dlechner@baylibre.com>,
	Ayush Singh <ayush@beagleboard.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Hui Pu <hui.pu@gehealthcare.com>,
	Ian Ray <ian.ray@gehealthcare.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	devicetree-compiler@vger.kernel.org,
	devicetree@vger.kernel.org,
	devicetree-spec@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 00/74] Add support for dtb metadata and addon device-trees
Date: Thu, 10 Dec 2026 17:40:31 +0100
Message-ID: <20261210164033.645863-1-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260826094950.1088288-1-herve.codina@bootlin.com>
References: <20260826094950.1088288-1-herve.codina@bootlin.com>
X-Mailing-List: devicetree-spec@vger.kernel.org
List-Id: <devicetree-spec.vger.kernel.org>
List-Post: <mailto:devicetree-spec@vger.kernel.org>
List-Help: <mailto:devicetree-spec+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-spec+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-spec+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-spec+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Herve, all,

A data point from a user of this series.

We use addons for camera modules on two Arduino boards, the UNO Q
(QRB2210) and the VENTUNO Q (Monaco). Each board gets a small overlay
that adds its camera connectors to the stock mainline dtb and exports
the same symbols for every connector: connector, conn_i2c, conn_csi,
conn_pwr and conn_clk. One addon per camera module (IMX219, OV5647,
IMX577, IMX296, OV9281) then applies to any connector of either board
with fdtaddon -t /<connector>. This works on both boards.

The one piece missing was carrying /export/ symbols through
fdtoverlay: fdt_overlay_apply() did not handle the export symbol tags,
so the exports of the connectors overlay never reached the merged
tree. I added that on top of RFC v2 (2 commits, with a test that runs
fdtoverlay and then fdtaddon):

  https://github.com/SuMere/dtc/commit/73d316776d9fceb2804bcad15e4409157b08d883

I know v3 will change the implementation a lot; I'm happy to port this
on top of it and to test v3 on these boards.

Thanks,
Riccardo
