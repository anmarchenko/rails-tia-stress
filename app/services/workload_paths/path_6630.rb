# frozen_string_literal: true

module WorkloadPaths
  class Path6630
    INDEX = 6630
    MODEL_OFFSETS = [73, 134, 189, 12, 146, 96, 29, 56].freeze
    SALT = 89939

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
