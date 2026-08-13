# frozen_string_literal: true

module WorkloadPaths
  class Path5195
    INDEX = 5195
    MODEL_OFFSETS = [128, 78, 196, 44, 194, 52, 145, 87, 74, 37, 173, 2].freeze
    SALT = 94441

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
