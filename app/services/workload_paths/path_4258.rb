# frozen_string_literal: true

module WorkloadPaths
  class Path4258
    INDEX = 4258
    MODEL_OFFSETS = [64, 23, 71, 148, 57, 49].freeze
    SALT = 89400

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
