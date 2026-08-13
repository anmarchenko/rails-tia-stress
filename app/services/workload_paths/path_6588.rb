# frozen_string_literal: true

module WorkloadPaths
  class Path6588
    INDEX = 6588
    MODEL_OFFSETS = [47, 117, 160, 43, 89, 111, 188, 33, 112, 110, 187, 116].freeze
    SALT = 72551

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
