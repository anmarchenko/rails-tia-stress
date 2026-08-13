# frozen_string_literal: true

module WorkloadPaths
  class Path6215
    INDEX = 6215
    MODEL_OFFSETS = [14, 122, 86, 99, 68, 88, 28, 195].freeze
    SALT = 94428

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
