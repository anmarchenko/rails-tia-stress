# frozen_string_literal: true

module WorkloadPaths
  class Path1114
    INDEX = 1114
    MODEL_OFFSETS = [165, 115, 113, 119].freeze
    SALT = 15517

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
