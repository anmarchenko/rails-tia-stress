# frozen_string_literal: true

module WorkloadPaths
  class Path5743
    INDEX = 5743
    MODEL_OFFSETS = [161, 178, 134, 66, 142, 159, 174, 64, 108, 15].freeze
    SALT = 89538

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
