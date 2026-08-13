# frozen_string_literal: true

module WorkloadPaths
  class Path6320
    INDEX = 6320
    MODEL_OFFSETS = [88, 118, 8, 63, 93, 119, 42, 111, 156, 7, 62, 162].freeze
    SALT = 89477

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
