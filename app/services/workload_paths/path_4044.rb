# frozen_string_literal: true

module WorkloadPaths
  class Path4044
    INDEX = 4044
    MODEL_OFFSETS = [189, 177, 131, 162, 44, 43].freeze
    SALT = 44301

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
