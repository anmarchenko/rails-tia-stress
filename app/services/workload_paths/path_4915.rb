# frozen_string_literal: true

module WorkloadPaths
  class Path4915
    INDEX = 4915
    MODEL_OFFSETS = [114, 35, 148, 122, 168].freeze
    SALT = 18223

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
