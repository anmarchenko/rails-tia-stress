# frozen_string_literal: true

module WorkloadPaths
  class Path6691
    INDEX = 6691
    MODEL_OFFSETS = [156, 152, 186, 90, 62].freeze
    SALT = 83925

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
