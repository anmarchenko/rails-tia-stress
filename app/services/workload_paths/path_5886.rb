# frozen_string_literal: true

module WorkloadPaths
  class Path5886
    INDEX = 5886
    MODEL_OFFSETS = [85, 195, 142, 106, 59, 119, 159, 166, 26, 66, 102, 73].freeze
    SALT = 72272
    SHIFT = 18
    WINDOW = 3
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
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5886-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
