# frozen_string_literal: true

module WorkloadPaths
  class Path1030
    INDEX = 1030
    MODEL_OFFSETS = [26, 0, 29, 177, 167, 111, 80].freeze
    SALT = 88893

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
