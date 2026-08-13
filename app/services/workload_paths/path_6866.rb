# frozen_string_literal: true

module WorkloadPaths
  class Path6866
    INDEX = 6866
    MODEL_OFFSETS = [149, 64, 146, 65, 144, 63].freeze
    SALT = 74701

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
