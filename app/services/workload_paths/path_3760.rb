# frozen_string_literal: true

module WorkloadPaths
  class Path3760
    INDEX = 3760
    MODEL_OFFSETS = [37, 117, 39, 182, 55, 31, 27, 159].freeze
    SALT = 89213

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
