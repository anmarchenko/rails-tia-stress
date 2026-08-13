# frozen_string_literal: true

module WorkloadPaths
  class Path5517
    INDEX = 5517
    MODEL_OFFSETS = [80, 10, 158, 33, 87, 39, 133, 116, 159, 131, 85, 61].freeze
    SALT = 49846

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
