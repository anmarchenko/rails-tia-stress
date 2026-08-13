# frozen_string_literal: true

module WorkloadPaths
  class Path6885
    INDEX = 6885
    MODEL_OFFSETS = [84, 12, 116, 170, 42, 35, 63].freeze
    SALT = 62712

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
