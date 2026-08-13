# frozen_string_literal: true

module WorkloadPaths
  class Path3672
    INDEX = 3672
    MODEL_OFFSETS = [199, 21, 63, 57, 171, 153, 71, 33, 13, 19].freeze
    SALT = 15721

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
