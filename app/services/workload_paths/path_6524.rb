# frozen_string_literal: true

module WorkloadPaths
  class Path6524
    INDEX = 6524
    MODEL_OFFSETS = [25, 128, 196, 173, 123, 64, 163, 120].freeze
    SALT = 83735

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
