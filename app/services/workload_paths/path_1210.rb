# frozen_string_literal: true

module WorkloadPaths
  class Path1210
    INDEX = 1210
    MODEL_OFFSETS = [44, 122, 9, 140, 54, 73, 105, 160, 153, 126, 174].freeze
    SALT = 40876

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
