Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796976123;
	b=diLz+2/TOoYazoJ+i2esAnhICtkgkfzkMHmtzdJXA/fWzkqR1ChnsydW79AZQnvT4tvD
	 y5k+cUpVYWWO7NILZx3+OAe/U839YQOc7dkk9IUu3zcJaKSpz/6L9EUq9pZY5hC1RCPfz
	 aZI/TELbNyz46c5Iy8sTfdnVRQjUiFd+Xh/zYgkymV6uGKq5RuEMHGHyzH/i/TW3cJuLc
	 zus9Mv2zV1IALX9l70ENUyiAWHrbE0Gez0ngrLXp0SLX3aqMmgPvWAy+p5D0/MhNqqgSw
	 Ml1r0p3Oou/kOWqU9WAaLOfvgg4wasf0vA0YO7xjMu3F0IUKQV+tgFoZosUCHjgAlYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=flmH1tlC5VKXlByZ+Yt9f2VaPYbp7DvpvL4j3XyEyJk=;
	b=jYQ7p8m7O5bCJg9riyptJAtezsxzsjT060Ks7cbgL33r6UABOAJQd9CGLpkYWtjTKV0Z
	 aRGSbs7TWFjpfa52Z+6czggJqenUMqyoIAr/A/l3FMx9GtCJvj1OdLFfkJZKU7WFrkj0d
	 xaRG71MyfCb8S5jxT5i3ou3Q3sAdC3axd3CM0jBdPMvYWOAn9dfcU2xfz4rVRHMyRKW3y
	 OWEFjZmAw1xYHg4GWAaVTGKedAMCGEFby6s7CvG71uhAYtNE5KGL3y1w9o2JJP9DXNO/k
	 5FcMirr12tlS/4g1MnY+q9rxVVCWIxdQI5xNcIiJXgT1ZTViq5+jlk1K3u7XhkbWpXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Cuif6kQL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75A2606A327
	for <devicetree-spec@vger.kernel.org>; Fri, 11 Dec 2026 08:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E75A2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Cuif6kQL
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso568595e87.3
        for <devicetree-spec@vger.kernel.org>; Fri, 11 Dec 2026 00:02:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796976121; cv=none;
        d=google.com; s=arc-20260327;
        b=g2rW+w/czauX0s70Zq7naEi460brvi9JexGydLhINsAAcpD7F8bD5oBz0+ci3JaQ/K
         JlzQQrMobv5L412yrnY2mWu0hOJAvaUgMR5dHR1ZRP7teVifbhCg71lUvNI7QmerlCEW
         8+f4mSzN613AU0oo3KjVM5MEtQVRGYlHFJEjG4G+plE79wdjbd8Lu/U3j6k2izc04XP2
         g6yCRyJomXnFbOmrO5gr2iosYA0/7fdLIj3fCNkcqFFnLt1nayhAYCEeo3GkvCS9koVP
         t9HD2ryYwvuWTESwiGyj2rAflHN+E2+VYx0DQOeMvF9/ifzTLbk87mzWPIyXhe4bJPsK
         8z1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=flmH1tlC5VKXlByZ+Yt9f2VaPYbp7DvpvL4j3XyEyJk=;
        fh=xNDzILEWQoaTuMf6A3934U6E4hXqS5Q9CU2vZQVY6Qs=;
        b=k648y1XBQjc6jei3D3ljAFlYhNWCzSN/DvluzDAFeiyzqqgtFSEq0MfKuTmXira4NV
         v3WKNNJehgwtX8a+7oVChMZQeUZ2OgIcjSgvIPBBBM1rARRvE+c/7tZdVjMfZUfYXChE
         x7/4vrxnE9VSG5W4KI0Dhct+i7RwGmqS2ItefKlUjsg1TceuQQz+0fUCNWAlz5nZd0Cp
         s4cAkYymeoHiqrkpzaNJRV0IxzYHYycEvPGPx3M4qzWzk6jMjz5i1xHZS+gXKeSjHt+M
         JWbSwaPQemBsJmekPOg/WJeSD3tICCvZFfqfD4veVPKPjrqhV70AB28zVGPtZ9VAFS/3
         g+ew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796976121; x=1797580921; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=flmH1tlC5VKXlByZ+Yt9f2VaPYbp7DvpvL4j3XyEyJk=;
        b=Cuif6kQLslr9uS3VPLl/MoNgeci037tYhzv1RF3+x8mrHbmsqLEJD393A0Cc/CF51h
         Qzv75Gnu4aVAvO/zCQ/z4wnXscKe8L6ERw5V9PEJB0xolXjicgOAvceLQ+1fUieyH51S
         5qrBxtisP+pa8gTCXp5Xn/ZqhJp63abJkkNuc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976121; x=1797580921;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=flmH1tlC5VKXlByZ+Yt9f2VaPYbp7DvpvL4j3XyEyJk=;
        b=Xzmb1C0i4uE123VFwiyPX1UOTHHOFQVZ37AUDCKmLx1DIeIPzbBbiCMGiaz3giFpgT
         RoE8OjapVbd7afs+mWkTHMf0wDIZlSMaRC1sdvhU4fqZP22TvFdyTJZSDuOEy6J/Rpxt
         cIJxv7YK9QEQ4vNG39y8XMJqUAU5c2uRLtqp2pP+kidKd68u4K0sPa4mS+GsIo6MZcQM
         jTVDVEnNS2Mf1T9iLqWen4Hq+qE1QJVPGnbDddn1XC9XUKLHYQWYH6cSjUAF/wcEs1IU
         ceCAp0NdHxxSN8/apgG5HGjRvjRtWvOmDDQZYz9DD7NXJSSH2SrMk5ZulomzWSjU7OiC
         fe4Q==
X-Forwarded-Encrypted: i=1; AL+hErGUX4QCcUcx3YNhCHNXtv7XZYUkF3MSqs3fxPijEhiFt/9KGDZQw0glS/h7uApjjwV4BtPFI6HdsTC4f7shMD0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2bs2vQjT2emA1vI2jhaVvOz74boiLY1EcF2PVtW4quDcR+7BU
	//mEeEyBGkaEvyclP8Qi4h2PYrfY+xkrMACdXOxtaLdRm/Kg/1uGMyMDLb3EM7z07gv3QAKeoNK
	FHF/9eJId4LVWKpH4o7NMWozdrw7sDo3wDML1nOWAyw==
X-Gm-Gg: AZFdTZfsDs+0c/UXjdRPf0T5PrbAVs5yhWwY5hpV/zE+4YtaGtEX2r1VruhoRB3PxHR
	Wb9lxf4GTUvk93JpfKTHA8MBArd8vbugb5Q1PEWcHrfwDCJTeQoliPm6+p3FhN59e1Kgx/D14yr
	A729GhzitvYFBPYKYrw4fWJ+BXFq08yvoBMpEOYPTHoSe9ELb5TqxBt964HU/BS77TImt13p39O
	Eu1SwSYXnU9d6idEEK4baEhh5HWt4EBF+7RrucSJ5unyd0NjpHtLH+Elp6uWOXTLwF1LbqDauDC
	3/+F78whYQqm1me5dEqlM+YihFKTtN50ejsnP2HTf1BlruTkyEH2gbtxpQcIQUc/y2btSR5VUek
	+plrLfHUac+DZ7NTw5zzilhaQykbQhC0dUQxp
X-Received: by 2002:a05:6512:131d:b0:5c3:3614:c404 with SMTP id
 2adb3069b0e04-5c50556bf08mr426264e87.60.1796976121017; Fri, 11 Dec 2026
 00:02:01 -0800 (PST)
X-Mailing-List: devicetree-spec@vger.kernel.org
List-Id: <devicetree-spec.vger.kernel.org>
List-Post: <mailto:devicetree-spec@vger.kernel.org>
List-Help: <mailto:devicetree-spec+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree-spec+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree-spec+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree-spec+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260826094950.1088288-1-herve.codina@bootlin.com>
 <20261210164033.645863-1-r.mereu.kernel@arduino.cc> <20261210183801.247a46d1@bootlin.com>
 <179692772376.542836.16556701436276040902@ping.linuxembedded.co.uk>
In-Reply-To: <179692772376.542836.16556701436276040902@ping.linuxembedded.co.uk>
From: Riccardo Mereu Linux Kernel <r.mereu.kernel@arduino.cc>
Date: Fri, 11 Dec 2026 09:01:49 +0100
X-Gm-Features: Aa3M54rcO84gxf-PjC_wnKnAwwQDX2U2XYwKn9YBgnxvGf_hkZ_wcqCZdV2fw6c
Message-ID: <CAKA1JhbeyJ=fV4jEFQ+vBvmhLFpYgSUdQRkN4X7MeK79rOpr_w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 00/74] Add support for dtb metadata and addon device-trees
To: Kieran Bingham <kieran.bingham@ideasonboard.com>
Cc: David Gibson <david@gibson.dropbear.id.au>, Herve Codina <herve.codina@bootlin.com>, 
	Srinivas Kandagatla <srini@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, l.rinaldi@arduino.cc, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, David Lechner <dlechner@baylibre.com>, 
	Ayush Singh <ayush@beagleboard.org>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Hui Pu <hui.pu@gehealthcare.com>, Ian Ray <ian.ray@gehealthcare.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	devicetree-compiler@vger.kernel.org, devicetree@vger.kernel.org, 
	devicetree-spec@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

[...]
>
> Well - I guess I should share what I have worked on too.
>
>  - https://git.ideasonboard.com/camera/dt-overlays/pulls/25
>
> I got stuck for a while with things not compiling, but that pr now has a
> compiling dt-addon for the imx708, but I haven't got as far as testing
> on hardware or applying yet.
>
> I was going to try to integrate more module examples and try out on a
> combination of boards.
>
> Looks like Riccardo has beaten me to doing the UnoQ ones!
>
> But that's very interesting. I have an UnoQ in my board farm so I can
> test and support on there too.
>
> Riccardo, I'd love to see your work in progress and build with you
> instead of in parallel!
>
> Is it public ?

HI Kieran!
Warning! It's still a work in progress.
Here my repos
https://github.com/arduino/arduino-device-tree-overlays/tree/addons
https://github.com/SuMere/dtc/commits/overlay-exports-gh

feel free to send PRs.

> Kieran

[...]
