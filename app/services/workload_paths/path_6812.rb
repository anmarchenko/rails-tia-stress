# frozen_string_literal: true

module WorkloadPaths
  class Path6812
    INDEX = 6812
    MODEL_OFFSETS = [95, 173, 96, 196, 155, 11, 171, 43, 48, 153, 157, 192].freeze
    SALT = 65848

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
