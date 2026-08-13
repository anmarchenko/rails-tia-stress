# frozen_string_literal: true

module WorkloadPaths
  class Path6908
    INDEX = 6908
    MODEL_OFFSETS = [18, 107, 172, 2, 186, 33].freeze
    SALT = 81659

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
