# frozen_string_literal: true

module WorkloadPaths
  class Path4533
    INDEX = 4533
    MODEL_OFFSETS = [122, 184, 43, 94, 185, 40, 132, 77, 110, 156].freeze
    SALT = 92894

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
