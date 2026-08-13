# frozen_string_literal: true

module WorkloadPaths
  class Path2828
    INDEX = 2828
    MODEL_OFFSETS = [71, 27, 77, 73, 30, 75, 157, 197, 46, 15].freeze
    SALT = 44716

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
