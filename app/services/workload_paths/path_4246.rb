# frozen_string_literal: true

module WorkloadPaths
  class Path4246
    INDEX = 4246
    MODEL_OFFSETS = [109, 163, 25, 54, 78, 29, 149, 95, 152, 45].freeze
    SALT = 81715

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
