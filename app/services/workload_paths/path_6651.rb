# frozen_string_literal: true

module WorkloadPaths
  class Path6651
    INDEX = 6651
    MODEL_OFFSETS = [199, 152, 50, 141, 34, 26, 113, 7, 57].freeze
    SALT = 77990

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
