# frozen_string_literal: true

module WorkloadPaths
  class Path0976
    INDEX = 976
    MODEL_OFFSETS = [171, 151, 9, 145, 101, 175, 162, 198, 63, 121].freeze
    SALT = 62894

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
