# frozen_string_literal: true

module WorkloadPaths
  class Path0184
    INDEX = 184
    MODEL_OFFSETS = [111, 145, 77, 129, 183, 57, 153, 157, 7].freeze
    SALT = 41446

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
