# frozen_string_literal: true

module WorkloadPaths
  class Path7000
    INDEX = 7000
    MODEL_OFFSETS = [199, 71, 102, 19, 23, 146, 2].freeze
    SALT = 33269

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
