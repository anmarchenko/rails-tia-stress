# frozen_string_literal: true

module WorkloadPaths
  class Path3544
    INDEX = 3544
    MODEL_OFFSETS = [79, 123, 83, 143, 90, 137].freeze
    SALT = 10504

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
