# frozen_string_literal: true

module WorkloadPaths
  class Path4601
    INDEX = 4601
    MODEL_OFFSETS = [0, 174, 81, 172, 108].freeze
    SALT = 34074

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
