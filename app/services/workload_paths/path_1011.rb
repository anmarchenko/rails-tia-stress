# frozen_string_literal: true

module WorkloadPaths
  class Path1011
    INDEX = 1011
    MODEL_OFFSETS = [10, 135, 59].freeze
    SALT = 73970
    SHIFT = 12
    WINDOW = 5
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1011-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
