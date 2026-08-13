# frozen_string_literal: true

module WorkloadPaths
  class Path6676
    INDEX = 6676
    MODEL_OFFSETS = [129, 169, 80, 125, 193, 102, 108, 75, 161].freeze
    SALT = 28700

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
