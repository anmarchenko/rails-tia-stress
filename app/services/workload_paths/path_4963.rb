# frozen_string_literal: true

module WorkloadPaths
  class Path4963
    INDEX = 4963
    MODEL_OFFSETS = [70, 139, 36, 89, 195, 16, 88, 41, 46, 162, 42, 75].freeze
    SALT = 70820
    SHIFT = 18
    WINDOW = 4
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4963-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
