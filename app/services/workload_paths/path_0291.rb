# frozen_string_literal: true

module WorkloadPaths
  class Path0291
    INDEX = 291
    MODEL_OFFSETS = [1, 154, 148, 135, 182, 31, 146, 90, 136, 8, 172, 159].freeze
    SALT = 55300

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
