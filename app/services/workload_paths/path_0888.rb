# frozen_string_literal: true

module WorkloadPaths
  class Path0888
    INDEX = 888
    MODEL_OFFSETS = [126, 62, 148, 94, 186, 140, 87, 79].freeze
    SALT = 59614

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
