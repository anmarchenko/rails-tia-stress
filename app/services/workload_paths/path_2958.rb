# frozen_string_literal: true

module WorkloadPaths
  class Path2958
    INDEX = 2958
    MODEL_OFFSETS = [157, 22, 163, 86, 7, 53, 127, 130].freeze
    SALT = 81517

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
