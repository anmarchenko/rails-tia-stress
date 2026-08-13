# frozen_string_literal: true

module WorkloadPaths
  class Path1244
    INDEX = 1244
    MODEL_OFFSETS = [14, 190, 160, 157, 136, 163, 83, 52, 43].freeze
    SALT = 72301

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
