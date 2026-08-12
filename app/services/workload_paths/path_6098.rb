# frozen_string_literal: true

module WorkloadPaths
  class Path6098
    INDEX = 6098
    MODEL_OFFSETS = [178, 157, 147, 184, 162, 31, 197, 52, 104, 97, 114, 86].freeze
    SALT = 86821
    SHIFT = 3
    WINDOW = 2
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6098-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
