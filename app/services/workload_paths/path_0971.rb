# frozen_string_literal: true

module WorkloadPaths
  class Path0971
    INDEX = 971
    MODEL_OFFSETS = [48, 91, 98, 73, 122, 154, 172, 108, 175, 82, 157, 170].freeze
    SALT = 89703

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
