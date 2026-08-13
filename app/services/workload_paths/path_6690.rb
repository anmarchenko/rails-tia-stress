# frozen_string_literal: true

module WorkloadPaths
  class Path6690
    INDEX = 6690
    MODEL_OFFSETS = [78, 125, 191, 138, 9, 89, 6, 21, 137].freeze
    SALT = 24705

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
