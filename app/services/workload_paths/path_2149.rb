# frozen_string_literal: true

module WorkloadPaths
  class Path2149
    INDEX = 2149
    MODEL_OFFSETS = [6, 148, 18, 138, 65, 0, 9, 155, 56, 53, 173, 42].freeze
    SALT = 30367

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
