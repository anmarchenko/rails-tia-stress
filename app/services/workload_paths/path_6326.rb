# frozen_string_literal: true

module WorkloadPaths
  class Path6326
    INDEX = 6326
    MODEL_OFFSETS = [48, 168, 125, 4, 88, 198, 95, 162].freeze
    SALT = 29701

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
