# frozen_string_literal: true

module WorkloadPaths
  class Path0175
    INDEX = 175
    MODEL_OFFSETS = [174, 58, 190, 161, 123, 182, 143, 113, 159].freeze
    SALT = 73546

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
