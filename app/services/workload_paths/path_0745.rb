# frozen_string_literal: true

module WorkloadPaths
  class Path0745
    INDEX = 745
    MODEL_OFFSETS = [158, 97, 155, 144, 54, 119].freeze
    SALT = 80548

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
