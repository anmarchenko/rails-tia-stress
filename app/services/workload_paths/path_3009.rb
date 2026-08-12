# frozen_string_literal: true

module WorkloadPaths
  class Path3009
    INDEX = 3009
    MODEL_OFFSETS = [54, 152, 55, 176, 74, 8, 83, 159, 114, 103, 151, 136].freeze
    SALT = 52745
    SHIFT = 2
    WINDOW = 3
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3009-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
