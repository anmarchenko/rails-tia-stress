# frozen_string_literal: true

module WorkloadPaths
  class Path5254
    INDEX = 5254
    MODEL_OFFSETS = [149, 186, 13, 155, 45, 53, 144].freeze
    SALT = 76896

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
