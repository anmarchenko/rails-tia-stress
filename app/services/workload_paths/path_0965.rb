# frozen_string_literal: true

module WorkloadPaths
  class Path0965
    INDEX = 965
    MODEL_OFFSETS = [68, 87, 164, 174, 176, 142, 159, 29].freeze
    SALT = 14137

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
