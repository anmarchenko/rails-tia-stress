# frozen_string_literal: true

module WorkloadPaths
  class Path6466
    INDEX = 6466
    MODEL_OFFSETS = [152, 65, 168, 132, 158, 78, 195, 173, 174, 8, 146, 101].freeze
    SALT = 91929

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
